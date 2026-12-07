// Adds one "skill + level" row to the Required Skills box of the Post Job and Edit Job pages.
function addSkillRow(name, level) {
	var box = document.getElementById('skillRows');
	if (!box) {
		return;
	}
	var row = document.createElement('div');
	row.className = 'row g-2 mb-2 skill-row';
	row.innerHTML = '<div class="col-7"><input type="text" name="skill" maxlength="50" class="form-control" placeholder="Skill, e.g. Java" aria-label="Skill"></div>'
		+ '<div class="col-4"><select name="level" class="form-select" aria-label="Level">'
		+ '<option value="1">Beginner</option><option value="2">Intermediate</option><option value="3">Advanced</option></select></div>'
		+ '<div class="col-1 d-grid"><button type="button" class="btn btn-outline-danger" aria-label="Remove skill">x</button></div>';
	row.querySelector('button').onclick = function () {
		row.parentNode.removeChild(row);
	};
	if (name) {
		row.querySelector('input').value = name;
	}
	if (level) {
		row.querySelector('select').value = String(level);
	}
	box.appendChild(row);
}
