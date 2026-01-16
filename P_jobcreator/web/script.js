const App = {
    open(data) {
        document.getElementById('app').classList.remove('hidden');
        if (data.jobs) Jobs.loadList(data.jobs);
        Ranks.reset();
    },
    close() {
        document.getElementById('app').classList.add('hidden');
        fetch(`https://${GetParentResourceName()}/close`, { method: 'POST' });
    }
};

const Navigation = {
    switch(viewName) {
        document.querySelectorAll('.view').forEach(el => el.classList.add('hidden'));
        document.getElementById(`view-${viewName}`).classList.remove('hidden');

        document.querySelectorAll('nav button').forEach(el => el.classList.remove('active'));
        event.currentTarget.classList.add('active');
    }
};

const Ranks = {
    list: [],

    reset() {
        this.list = [];
        document.getElementById('rank-list').innerHTML = '';
        // Add default Boss rank
        this.add({ grade: 0, name: 'recruit', label: 'Recluta', salary: 500 });
        this.add({ grade: 1, name: 'boss', label: 'Jefe', salary: 2000 });
    },

    add(data = null) {
        const grade = data ? data.grade : this.list.length;
        const name = data ? data.name : '';
        const label = data ? data.label : '';
        const salary = data ? data.salary : 1000;

        const div = document.createElement('div');
        div.className = 'rank-item';
        div.dataset.id = grade;
        div.innerHTML = `
            <span style="color:var(--text-secondary)">Grado ${grade}</span>
            <input type="text" class="r-name" placeholder="ID (ej: oficial)" value="${name}">
            <input type="text" class="r-label" placeholder="Etiqueta (ej: Oficial)" value="${label}">
            <input type="number" class="r-salary" placeholder="Salario" value="${salary}">
            <button class="btn-icon" onclick="this.parentElement.remove()"><i class="fa-solid fa-trash"></i></button>
        `;
        document.getElementById('rank-list').appendChild(div);
    },

    collect() {
        const ranks = [];
        document.querySelectorAll('.rank-item').forEach((el, index) => {
            ranks.push({
                grade: index,
                name: el.querySelector('.r-name').value,
                label: el.querySelector('.r-label').value,
                salary: parseInt(el.querySelector('.r-salary').value) || 0
            });
        });
        return ranks;
    }
};

const Jobs = {
    create() {
        const name = document.getElementById('job-name').value.trim();
        const label = document.getElementById('job-label').value.trim();
        const whitelisted = document.getElementById('job-whitelisted').checked;
        const grades = Ranks.collect();

        if (!name || !label) return; // Add better validation UI

        fetch(`https://${GetParentResourceName()}/createJob`, {
            method: 'POST',
            body: JSON.stringify({
                name, label, whitelisted, grades
            })
        }).then(() => App.close());
    },

    loadList(jobs) {
        const container = document.getElementById('job-browser');
        container.innerHTML = '';
        jobs.forEach(job => {
            container.innerHTML += `
                <div style="background:var(--surface); padding:1rem; border-radius:8px; border:1px solid var(--border);">
                    <h3 style="color:white; margin-bottom:5px;">${job.label}</h3>
                    <span style="color:var(--text-secondary); font-size:0.8rem;">ID: ${job.name}</span>
                </div>
            `;
        });
    }
};

window.addEventListener('message', (event) => {
    if (event.data.action === 'open') App.open(event.data);
});

document.addEventListener('keydown', (e) => {
    if (e.key === 'Escape') App.close();
});
