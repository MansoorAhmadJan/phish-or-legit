begin;

create table public.scenarios (
  id smallint primary key,
  channel text not null,
  sender text not null,
  subject text not null,
  message text not null,
  verdict text not null check (verdict in ('phish', 'legit')),
  clue text not null,
  safe_action text not null
);

alter table public.scenarios enable row level security;
revoke all on public.scenarios from anon, authenticated;
grant select on public.scenarios to anon, authenticated;
create policy "Anyone can read training scenarios"
  on public.scenarios for select to anon, authenticated using (true);

insert into public.scenarios values
(1, 'Campus email', 'Unknown sender', 'Scholarship status',
 'A message claims your scholarship will be cancelled today and asks for your student portal password.',
 'phish', 'A real scholarship office has no reason to ask for your password.',
 'Open the student portal yourself or ask the scholarship office using its listed number.'),
(2, 'Student portal', 'Examination office', 'Updated exam room',
 'After signing in through your usual university portal, you see a notice that tomorrow’s exam has moved to Room 204.',
 'legit', 'You found the notice inside the portal you opened independently. It asks for no sensitive information.',
 'Use the timetable in the portal to confirm the new room.'),
(3, 'Class group', 'Unrecognized number', 'Lab registration',
 'A new group member says they can register your lab seat if you send them the one-time code you just received.',
 'phish', 'A verification code proves control of your account. Sharing it can give someone access.',
 'Keep the code private and contact your lab coordinator through a known channel.'),
(4, 'Campus app', 'Library desk', 'Book due tomorrow',
 'The library app you normally use shows a reminder for a book listed under your current loans.',
 'legit', 'The title and due date match a loan you can see in your account.',
 'Use the library app directly to renew the loan or return the book.'),
(5, 'Campus email', 'Unverified account', 'Hostel deposit update',
 'An email says the hostel’s payment details changed and asks you to pay a personal account today.',
 'phish', 'An urgent change to payment instructions from an unverified source is a warning sign.',
 'Confirm the approved payment method with the hostel office before sending money.');

commit;
