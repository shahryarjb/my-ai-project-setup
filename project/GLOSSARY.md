# Glossary

One word for one thing. The words of a tenant are the host's.

| Word | Meaning |
|---|---|
| Site | a tenant of the CMS; its rows carry `site_id` |
| Master user | a user with no `site_id`: reaches every site, limited by permissions |
| Site user | a user of one site: reads and writes only that site |
| Global record | a row with no `site_id`, seen by every site and written only by a master |

<!-- FIT: the words of this project -->
