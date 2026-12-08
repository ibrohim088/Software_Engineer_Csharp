-- MIDTORN EXAM  ----------------------------------

/*
Variant 7 — Mobil Operator
Jadvalar:
1. users(id, phone UNIQUE, tariff_id FK)
2. tariffs(id, name, price)
3. calls(id, user_id FK, duration, call_date)
*/

create table users
(
    id        serial primary key,
    phone     varchar unique not null,
    tariff_id integer references tariffs (id)
);

insert into users (phone, tariff_id)
values ('998-90-123-12-12', 1),
       ('998-91-123-12-12', 1),
       ('998-92-123-12-12', 2),
       ('998-93-123-12-12', 3),
       ('998-94-123-12-12', 3);

select * from users;

create table tariffs
(
    id    serial primary key,
    name  varchar not null,
    price int     not null
);

insert into tariffs (name, price)
values ('tariffs-1', 1500),
       ('tariffs-2', 2500),
       ('tariffs-3', 3500);

select * from tariffs;

create table calls
(
    id        serial primary key,
    user_id   integer references users (id),
    duration  int     not null,
    call_date varchar not null
);

insert into calls (user_id, duration, call_date)
values (1, 180, '15.11.2026'),
       (1, 60, '16.11.2026'),
       (1, 20, '16.11.2026'),
       (1, 60, '16.11.2026'),
       (2, 320, '17.11.2026'),
       (2, 320, '17.11.2026'),
       (2, 220, '18.11.2026'),
       (3, 380, '18.11.2026'),
       (4, 0, '18.11.2026');

select * from calls;
-- 60minut -> 1h
-- 120minut  -> 2h

/*
Savollar:
1. Barcha tariflar.
select * from tariffs;

2. Telefon raqamlari “90” bilan boshlanadigan foydalanuvchilar.
select * from users where phone like '%90%';

3. Eng uzun 5 qo‘ng‘iroq.
select * from calls order by calls.duration limit 5;

4. Har bir foydalanuvchi bo‘yicha jami qo‘ng‘iroq davomiyligi.
select c.user_id, sum(c.duration) as max_duration from calls as c  group by c.user_id order by max_duration desc;

5. JOIN users + tariffs.
select * from users as u join tariffs as t on u.tariff_id = t.id;

6. Hech qachon qo‘ng‘iroq qilmagan foydalanuvchilar.
select * from calls where duration = 0;

7. UNION ALL: uzun (>10 daqiqa) va qisqa (<10 daqiqa).
select id, user_id, duration, 'uzun' from calls where duration > 100
union all
select id, user_id, duration, 'qisqa' from calls where duration < 100;

8. ON CONFLICT(phone) bilan INSERT/UPDATE. - otilmagan hali
*/