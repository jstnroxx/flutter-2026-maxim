# Level 4
Widget can be const, have its own rebuild scope, appear in DevTools, and be tested,
whereas a method can not do all of this. So it is better to avoid
_buildBody, _buildHeader, etc.