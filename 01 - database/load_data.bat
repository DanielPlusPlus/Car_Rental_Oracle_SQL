set username=root
set password=root

pushd "%~dp0data"

sqlldr %username%/%password% "engine_type.ctl"
sqlldr %username%/%password% "fuel_type.ctl"
sqlldr %username%/%password% "engine.ctl"
sqlldr %username%/%password% "category.ctl"
sqlldr %username%/%password% "brake_system.ctl"
sqlldr %username%/%password% "transmission_type.ctl"
sqlldr %username%/%password% "transmission.ctl"
sqlldr %username%/%password% "color.ctl"
sqlldr %username%/%password% "body_type.ctl"
sqlldr %username%/%password% "body.ctl"
sqlldr %username%/%password% "brand.ctl"
sqlldr %username%/%password% "model.ctl"
sqlldr %username%/%password% "car.ctl"
sqlldr %username%/%password% "payment.ctl"
sqlldr %username%/%password% "employee.ctl"
sqlldr %username%/%password% "province.ctl"
sqlldr %username%/%password% "city.ctl"
sqlldr %username%/%password% "street.ctl"
sqlldr %username%/%password% "customer.ctl"
sqlldr %username%/%password% "rental.ctl"

popd
