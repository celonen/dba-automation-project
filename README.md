# DBA Automation – DBAD26

En simulerad databasdriftmiljö för kursen Automation och skripting.
Alla data, loggar och konfigurationsvärden är fiktiva. Ingen databashanterare behövs.

## Startfiler
- `logs/demo.log`: demonstrationslogg för lärarens exempel.
- `logs/database.log`: loggfil för studentens praktiska arbete.
- `config/database.conf`: simulerad konfiguration.
- `data/`: fiktiva CSV-filer för backupövningar.

## Instructions

### Log analysis
Run the database.log from the project root:

	bash scripts/analyze-log.sh

The report is saved in reports/errors.txt

### Backup and configuration
Run the configure.sh script from the project root:

	bash scripts/configure.sh

Generated backups are stored in backups/.

### Local Ansible playbook
Run the Ansible playbook from the root:

	ansible-playbook -i ansible/inventory.yml ansible/playbook.yml

The playbook creates backups/playbook-managed, sets max_connections=150 and applies directory/file permissions.	


## L1 - Log analysis

Run the demo.log from the project root:

	bash scripts/analyze-demo.sh

The report is saved in reports/demo-errors.txt


## L2 - Backup and configuration

Run from the project root:
	
	bash scripts/backup-demo.sh
	bash scripts/configure-demo.sh
	bash scripts/configure-demo-vg.sh

Generated backups are stored in backups/.


## L3 - Local Ansible demo

Run from the project root:

	ansible-playbook -i ansible/inventory.yml ansible/demo.yml

The playbook creates backups/demo-managed, sets log_level=ERROR and applies directory/file permissions. 
